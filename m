Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497968;
	b=0Ghj4DRIcvRG/cxeh1YNVxHPzBXcqkhwa4sEQeXhlpNFc5kzucE/PwMwnnwsU3yTNo06
	 b7jdoOLOqzs+VFPas1nc6SQEowTVPW4K+aqIrIWOO7g4wucmAg/j5/NQuAywJEc0NCIVE
	 N5/iMXLOl7fqott3yEV18F7wwS06hM8r2FpPVw70oWznzSmT04wIlQwCri/HUhV8IJJYP
	 usJOjlkToKj0Qa9CroAC3xIkgyS1PRZXYFoBMOgTUu0tTrSlumkOj8W4ZP/bjqWYhyE3m
	 3NTjlXg4zeDSFVR7DUdSDf4y8t4I4U1loc4ZwvxoSkw/3hRUqhD83ECUhDStjlHB1lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Q6NYHEAfTYVdHrZkgfhOqgf8lDNwx+ALnBC01WQtHdU=;
	b=2YL73FefLVPmvkYYsF7G6iSBzGMJdQ6nU8DQMqza5S5QaHFxDwyir5TNLb7N2u4RwYin
	 +MKvQQeF/jzvVfMatKJJP4wNku3OBQHCb7zxLDk6ByqFzQboEb1dccP3W979ZgrT6YOT5
	 6Unj4DSSoZ38Gxg5TTv6LoqiPFQdfLmfERCpMF3L+WaUHDy9915MLMXUStBkz+YlkHoKL
	 DqKet1B3j8KK05fiBTviQRe7kqERSpdSM2N87FvRv0MUAUU+7Zqg+IKo6gIbl1BrtbwhD
	 zgGQJ17CdtJv1fa2yX5zygm+70AowWaBLzYkMjazedo2o5IBVlH/JTnujTqpkFFeXCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pJHjoAq7;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF9AB606A681
	for <syzbot@lists.linux.dev>; Thu, 17 Dec 2026 08:59:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF9AB606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pJHjoAq7
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso472784a12.3
        for <syzbot@lists.linux.dev>; Thu, 17 Dec 2026 00:59:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797497966; x=1798102766; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q6NYHEAfTYVdHrZkgfhOqgf8lDNwx+ALnBC01WQtHdU=;
        b=pJHjoAq7iwDDogGN11gnOUwsvlEoQkVRQO2jVPaSiw+mXxT10r80PkmM7I7dfsN+rY
         5i9TrjqGjwcYl7BwFMVlCvZVoXY7J8Rst89JcRgwyaQn3I0uSRNDGP4D8OaZNHSXKhjy
         EqA1P/jF2MdgnME+FR/oM/ot+WCncy1rQF0rFITMfcXLCclh88u5VajxY6CICBf87Tzv
         byEQwPJwBbg9q6i75MJ2V9V02+bC59hs7qlcPjH9OUwPnpQzsmPvZP2P2RrN0GXOJ/oI
         cOsxeaWQ9b2Cav37ylT4bgvwn21hzI90R4tZlNObFeY2u6Sg3d9Be+yjpvnvAtJfwtpb
         5jXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797497966; x=1798102766;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q6NYHEAfTYVdHrZkgfhOqgf8lDNwx+ALnBC01WQtHdU=;
        b=BeNWybXYdNBTFidPtM18DGNDYOJGnAcoF99TpumGVs/Miy0eIxzyEEmkTJpI/PnkyH
         qzDNOMv5TCAu12zsVtPDtPkiaCAAbU70mV+6vuf3DTkKpwzp8umZJ2evG1q0XhsZHp39
         QLozpkoSSnRCW7nu+Coczy9IB+U8MO+vuzZGf++hdD9FGhWl4DzOPlkWVFTtsbIiGbCA
         KPCjjxdIr02IorgqSumeDhQXqNHHyLvXsKN66ZREYCB9ZSqd7NyfdFkKy3FNLtt1mAoG
         JXUbLiYGVC8EnXlFhiYz/PIWFX49m7YTmddnifROAJFYbtQuCWUuYRXLKAVbrw+ZqsE8
         21kQ==
X-Gm-Message-State: AB4q+uH7yc2kuHTYmjGEgutkOvfpwAb0tlwzP7smfuTVtWAxq1JO2sSO
	J6FsvT779PF5XIKFtD5ELA3QQh3lsbEFcVcsFVS4DW8cBPO9JTociiaX
X-Gm-Gg: AZFdTZfkjmhBic785S6VbMlyUfM7xdTqBAVnbmDXYOJAkf+0HDgN5dkWTSbx30b7VNc
	jaVC0RDrXQTaUifELyqIKVPjKt3m3Hp8y1dBDbijkYk7WgIUTr7PTCbTbu3XmUVnHookVDXF7+0
	T2/Bqkp7uqfJONMIBjDoAI1jE0qryCZCxnh1XR8aHl6fChbKbpiKBi/l9j4XB01twHr3ADZPTzz
	xLDxHFaef63rmYRScj6aTy32LnzqbxKfTHLTAzMmjuTiP/n6opqxeFfbC0YJbvTESeVQZNeJcBN
	j5erCx35fi593JVC0Nj0Um/90TiJKoQVhyo7d4AiezBCFKmMS4l3JkUIGxTzHplQq51z3Oyul2i
	qz43zJf2H7G/XsTe/kpVxJXE5Ou3tf9M49LIy2HycL4xXa7+0a9OrMAMoJDt3mMdFiLMcRGv9TN
	OcCnPNRLAidJ5Rj65XZ9xY3VBzop/nxqYSGwDICJwtql8VxIu+t7Rvuif52n+0zp70k4oRajuOW
	1wgarEM2pQrL85kcrbGUHPA6a+CBmXF5BGw0LJoB0P0h7fSDV9ymXOJEBamZjnfUZOpY2Bthct3
	rjzy2asKQU6q4imRDffv3Md41byk1AMpwd/GPA8NZsY4M+b4wGQ3lcb/49IK7MqHQarSaF90gme
	ycyAqHHfhQAkWQt4T3cEmcNwnxHkaE4D3bIIjLEUNllh25Hg7k/JMo1Vf7DHhkvGcDgtM48eCC9
	Ag0wMU82lEHOucm6y+a+KaEd9MJW65Jy3QWUfIHTEqt7GRoLZQYNMkIk/eeHV35sIzZorpQFy4a
	3hBJsuOhEXi
X-Received: by 2002:a05:6402:13cf:b0:6c5:4786:5794 with SMTP id 4fb4d7f45d1cf-6cb34c99e7bmr575689a12.11.1797497965829;
        Thu, 17 Dec 2026 00:59:25 -0800 (PST)
Received: from [192.168.100.100] (87-205-15-91.static.ip.netia.com.pl. [87.205.15.91])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b286d2sm2619254a12.17.2026.12.17.00.59.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 00:59:25 -0800 (PST)
Message-ID: <5d6fbb7c-68df-4091-acb0-7f4ad8bf3a4b@gmail.com>
Date: Thu, 17 Dec 2026 09:59:24 +0100
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC] media: dvb-core: fix dangling feed->ts pointer on
 start failure
To: syzbot <syzbot@kernel.org>, syzkaller-upstream-moderation@googlegroups.com
Cc: syzbot@lists.linux.dev
References: <68d8016f-dcd8-432d-a29f-c377ef0d5d2c@mail.kernel.org>
Content-Language: en-US
From: Krystian Kaniewski <krystianmkaniewski@gmail.com>
In-Reply-To: <68d8016f-dcd8-432d-a29f-c377ef0d5d2c@mail.kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/12/26 07:06, syzbot wrote:
> In dvb_dmxdev_start_feed(), allocate_ts_feed() previously wrote the
> allocated TS feed directly into feed->ts before tsfeed->set() and
> tsfeed->start_filtering() were called. If either call failed,
> release_ts_feed() marked the demux feed slot as DMX_STATE_FREE without
> clearing feed->ts. In addition, dvbdmx_allocate_ts_feed() assigned *ts_feed
> before calling dvb_dmx_filter_alloc(), leaving *ts_feed pointing to a freed
> slot if filter allocation failed, and dvb_dmxdev_filter_start() called
> dvb_dmxdev_filter_stop() on error, which returned immediately because
> filter->state was still DMXDEV_STATE_SET.
> 
> As a result, a failed PES filter start left a dangling feed->ts pointer on
> filter->feed.ts while the underlying dvb_demux_feed and dvb_demux_filter
> could be reallocated to another filter, such as a section filter. A
> subsequent DMX_REMOVE_PID ioctl on the PES filter saw filter->state >=
> DMXDEV_STATE_SET and feed->ts != NULL, causing dvb_dmxdev_remove_pid() to
> invoke stop_filtering() and release_ts_feed() on the active section feed.
> Once that slot was reused again, closing the filters triggered a double
> release and a NULL-pointer dereference (stack segment fault under KASAN) in
> dmx_section_feed_release_filter().
> 
> Move dvb_dmx_filter_alloc() in dvbdmx_allocate_ts_feed() before modifying
> feed fields or writing *ts_feed so an allocation failure leaves *ts_feed
> untouched. Stage the TS feed in a local variable in dvb_dmxdev_start_feed()
> and assign feed->ts only after allocation, set(), and start_filtering() all
> succeed. Finally, on a DMXDEV_TYPE_PES failure in
> dvb_dmxdev_filter_start(), unwind previously started feeds in reverse
> order, stopping, releasing, and clearing feed->ts on each instead of
> calling dvb_dmxdev_filter_stop().
> 
> Fixes: 1cb662a31449 ("V4L/DVB (12275): Add two new ioctls: DMX_ADD_PID and DMX_REMOVE_PID")
> Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
> Reported-by: syzbot+0529a977539b72cc00f1@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=0529a977539b72cc00f1
> Link: https://syzkaller.appspot.com/ai_job?id=4e7d24c3-7051-4d0b-8dd3-da64dc6115ca
> To: <linux-media@vger.kernel.org>
> To: "Mauro Carvalho Chehab" <mchehab@kernel.org>
> To: "Andreas Oberritter" <obi@linuxtv.org>
> Cc: "Hans Verkuil" <hverkuil@kernel.org>
> Cc: "Rituparna Warwatkar" <rwarwatkar@gmail.com>
> 
> ---
> diff --git a/drivers/media/dvb-core/dmxdev.c b/drivers/media/dvb-core/dmxdev.c
> index 6a825d9ba..26afa7902 100644
> --- a/drivers/media/dvb-core/dmxdev.c
> +++ b/drivers/media/dvb-core/dmxdev.c
> @@ -622,7 +622,7 @@ static int dvb_dmxdev_start_feed(struct dmxdev *dmxdev,
>  	int ret;
>  	int ts_type;
>  	enum dmx_ts_pes ts_pes;
> -	struct dmx_ts_feed *tsfeed;
> +	struct dmx_ts_feed *tsfeed = NULL;
>  
>  	feed->ts = NULL;
>  	otype = para->output;
> @@ -641,12 +641,11 @@ static int dvb_dmxdev_start_feed(struct dmxdev *dmxdev,
>  	else if (otype == DMX_OUT_TAP)
>  		ts_type |= TS_PACKET | TS_DEMUX | TS_PAYLOAD_ONLY;
>  
> -	ret = dmxdev->demux->allocate_ts_feed(dmxdev->demux, &feed->ts,
> +	ret = dmxdev->demux->allocate_ts_feed(dmxdev->demux, &tsfeed,
>  					      dvb_dmxdev_ts_callback);
>  	if (ret < 0)
>  		return ret;
>  
> -	tsfeed = feed->ts;
>  	tsfeed->priv = filter;
>  
>  	ret = tsfeed->set(tsfeed, feed->pid, ts_type, ts_pes, timeout);
> @@ -661,6 +660,7 @@ static int dvb_dmxdev_start_feed(struct dmxdev *dmxdev,
>  		return ret;
>  	}
>  
> +	feed->ts = tsfeed;
>  	return 0;
>  }
>  
> @@ -768,7 +768,14 @@ static int dvb_dmxdev_filter_start(struct dmxdev_filter *filter)
>  		list_for_each_entry(feed, &filter->feed.ts, next) {
>  			ret = dvb_dmxdev_start_feed(dmxdev, filter, feed);
>  			if (ret < 0) {
> -				dvb_dmxdev_filter_stop(filter);
> +				list_for_each_entry_continue_reverse(feed,
> +								     &filter->feed.ts,
> +								     next) {
> +					feed->ts->stop_filtering(feed->ts);
> +					dmxdev->demux->release_ts_feed(dmxdev->demux,
> +								       feed->ts);
> +					feed->ts = NULL;
> +				}
>  				return ret;
>  			}
>  		}
> diff --git a/drivers/media/dvb-core/dvb_demux.c b/drivers/media/dvb-core/dvb_demux.c
> index 290fc7961..4c7d6f9a2 100644
> --- a/drivers/media/dvb-core/dvb_demux.c
> +++ b/drivers/media/dvb-core/dvb_demux.c
> @@ -804,6 +804,13 @@ static int dvbdmx_allocate_ts_feed(struct dmx_demux *dmx,
>  		return -EBUSY;
>  	}
>  
> +	feed->filter = dvb_dmx_filter_alloc(demux);
> +	if (!feed->filter) {
> +		feed->state = DMX_STATE_FREE;
> +		mutex_unlock(&demux->mutex);
> +		return -EBUSY;
> +	}
> +
>  	feed->type = DMX_TYPE_TS;
>  	feed->cb.ts = callback;
>  	feed->demux = demux;
> @@ -819,13 +826,6 @@ static int dvbdmx_allocate_ts_feed(struct dmx_demux *dmx,
>  	(*ts_feed)->stop_filtering = dmx_ts_feed_stop_filtering;
>  	(*ts_feed)->set = dmx_ts_feed_set;
>  
> -	feed->filter = dvb_dmx_filter_alloc(demux);
> -	if (!feed->filter) {
> -		feed->state = DMX_STATE_FREE;
> -		mutex_unlock(&demux->mutex);
> -		return -EBUSY;
> -	}
> -
>  	feed->filter->type = DMX_TYPE_TS;
>  	feed->filter->feed = feed;
>  	feed->filter->state = DMX_STATE_READY;
> 
> 
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
Please make two changes to this patch. Drop the change to
dvb_dmxdev_filter_start(), and let dvb_dmxdev_remove_pid() remove the
matching PID even when feed->ts is NULL. Keep the fix in
dvb_dmxdev_start_feed() as it is.

The dvb_dmxdev_start_feed() change fixes the reported crash. Once
feed->ts is set only after a successful start, a failed set(),
start_filtering() or allocation leaves feed->ts NULL, and DMX_REMOVE_PID
can no longer stop and release a feed slot that another open file got in
the meantime.

With that change alone, DMX_REMOVE_PID returns 0 for the PID of a failed
start but keeps it in the list, because dvb_dmxdev_remove_pid() removes
only an entry whose feed->ts is set. The next DMX_START then fails again
with the same error. Before, the stale pointer made the entry look live,
so the PID was removed. The commit that added the ioctl says that it may
be called before or after the filter is started. Please remove every
matching entry, and call stop_filtering() and release_ts_feed() only
when feed->ts is set. Say in the commit message that DMX_REMOVE_PID now
also removes a PID of a filter that is set up but not running.

The unwind in dvb_dmxdev_filter_start() fixes a different bug. When a
filter has several PIDs and a later one fails to start, the feeds that
did start keep running, because dvb_dmxdev_filter_stop() returns early
below DMXDEV_STATE_GO. They leak, and their decoder slot stays taken.
The reproducer of this report has one PID per filter, so the unwind loop
never runs for it, and the commit message does not describe that leak. A
patch for exactly this leak, which changes the same lines, is already
pending on linux-media [1]. Keeping the hunk here mixes two fixes in one
patch and conflicts with that patch. When the hunk is dropped, also
remove the sentences of the commit message that describe it.

Apart from that, a few smaller points. The dvb_demux.c change is
correct, but dmxdev no longer needs it once dvb_dmxdev_start_feed()
keeps the feed in a local variable. It helps the other caller of
allocate_ts_feed(), dvb_net_feed_start(), which keeps a stale
priv->tsfeed after a failed allocation. Either drop it or say in the
commit message that it is there for dvb_net.

The commit message should describe the current code in the present tense
and explain the mechanism instead of listing the edits: the released
feed slot is handed out again, for example as the section feed of
another open file, DMX_REMOVE_PID then stops and releases it, and
closing the files later runs into an empty filter list in
dmx_section_feed_release_filter(). It can also say that set() fails for
a valid PID when another feed holds the decoder slot of the PES type,
not only for a PID above DMX_MAX_PID.

Please add this trailer:

  Cc: stable@vger.kernel.org

The NULL initializer of tsfeed is not needed and can go.

[1] https://lore.kernel.org/linux-media/179647135846.539241.8369050834268106639@yudikurniawan.com/

-- 
Krystian Kaniewski
