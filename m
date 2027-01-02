Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798848326;
	b=sBOmEB7HB2F/pjnUjSEUHUn07aNRSmMoU+DBlTTrrWO62mtRn9zr2259IvG+rbHUt9RQ
	 /Sr8Cxt1hnZIVvVw7jD+qOE+YGEKhB7nHaxFeqz+h2+tmh29MATbFGFoIYDHSINxOOvZe
	 K0WfNuiBlDEISxcyv66JDR7whapmt8IWj30T9K/4Vw/FWwlNIEpAldUIPc44wednpLxsq
	 A+AS73Y1gmOZFqhgwos/ApLgG3fxPaYAoHshCY7t9AAdB6JSJi51sk47y1czY1xFucXkx
	 Bb53jfBzC7ijZ0hCpJBlhsJoV2fewf8yQ+CKSqzAbR9JKQardNFPJFqItlwcIu9cfIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798848326;
	h=Received:Delivered-To:Received:DKIM-Signature:Message-ID:From:
	 Subject:Reply-To:To:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:Date;
	bh=nS/ldYCLMZTTaPWKJ6sbEjb2/QxiviI/7G+D1LtdwcQ=;
	b=ozCgicmjCqEwekq+NTe8cfGI+IUmFZQCGqXPHThohSf6KSp1HDXhSn2lonrQHo4XBlkc
	 KNrRb1HM4q+YN+DaMrobN7iW4M1ArFSp+DevKstkza8Usa8BkhkYbqIVBYZee3sIz0aRj
	 gvQoO8RrtUAKvr6u+3sn98Sq+5uDRpzM/vTA6nlFBxAf7kMGz/AzfnQlVJCva/Z/hTEDn
	 ZQNhKhmCLU1U9y2bI+ItvtXFMVblg0eVNGhjRRUtWFTe93cPHlEHwkiwtvIkoFppqcURI
	 76Ejr9MpO1eTF6EHioBy+afID3N8m3AXR5450ba5lZLqb9DFl8IqERN3rYMpU37zWXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l6AOSf34;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC00A606A683
	for <syzbot@lists.linux.dev>; Sat,  2 Jan 2027 00:05:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l6AOSf34
Received: by smtp.kernel.org (Postfix)
	id 94C731F000CA; Sat,  2 Jan 2027 00:05:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B7141F000C4;
	Sat,  2 Jan 2027 00:05:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798848326;
	bh=nS/ldYCLMZTTaPWKJ6sbEjb2/QxiviI/7G+D1LtdwcQ=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=l6AOSf34k7E8VGXhpRD8ln0e043JMSd9F9dozMXBqldkYjVZ7r0bEinEr6J6Zof1V
	 MNdwu/hbRRIcs0JAX5Nr9z+93sg3mkNbZmZWIf5aM3q/onwe++IUGTaLmJdMnjByCR
	 IGM6aCICBYrQuxa26vOvY9PcqfDGl2ao+UfdkF7XkwpnIeYMldvUNQRLTOCS+4bVXd
	 yHbPYHdrizPfFIt8KbCNAhZG/8Ot1mbspf5JYPqrsuTyfjcntITp4FH6/IhPAprRsC
	 YMZjmYY3fNlO1cYry+zyLf0nvfDnRfCODlWClaTEs/RUFBX5jJe/lLcKCNAfmjC/a0
	 F8rs0ZTYc042g==
Message-ID: <sashiko-outbox-295091@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ALSA: pcm: Fix race between non-atomic ops and drain
Reply-To: sashiko-reviews@lists.linux.dev
To: syzbot <syzbot@kernel.org>, linux-sound@vger.kernel.org
In-Reply-To: <0194bfbb-9316-4658-ae48-8fc293c86ecf@mail.kernel.org>
References: <0194bfbb-9316-4658-ae48-8fc293c86ecf@mail.kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Sat, 02 Jan 2027 00:05:25 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ALSA: pcm: incomplete buffer_accessing check before
  pause-resume in snd_pcm_drain()
- [Low] ALSA: pcm: Fixes trailer cites non-introducing commit
  acac7b5e0734
--

commit e78ed539c7101a363134c426d1b065534a431944
Author: Chase Fiore <chasefiore@gmail.com>

> ALSA: pcm: Fix race between non-atomic ops and drain
>
> Commit acac7b5e07349 ("ALSA: pcm: Fix race between non-atomic ops and
> trigger-start") prevented SNDRV_PCM_IOCTL_START from starting a stream
> during concurrent non-atomic operations (hw_params, hw_free, and prepare)
> by checking atomic_read(&runtime->buffer_accessing) < 0 in
> snd_pcm_pre_start(). However, SNDRV_PCM_IOCTL_DRAIN was overlooked: for a
> playback stream in SNDRV_PCM_STATE_PREPARED with queued data,
> snd_pcm_do_drain_init() calls snd_pcm_do_start() and snd_pcm_post_start()
> directly, bypassing snd_pcm_pre_start().
>
> When snd_pcm_drain() races with a concurrent snd_pcm_prepare(),
> snd_pcm_hw_params(), or snd_pcm_hw_free(), the drain path starts the stre=
am
> and sets runtime->state to SNDRV_PCM_STATE_DRAINING while the non-atomic
> operation holds runtime->buffer_accessing < 0. Once the non-atomic
> operation completes, it overwrites runtime->state back to PREPARED, SETUP,
> or OPEN while the hardware timer remains active and runtime->stop_operati=
ng
> stays false. Because snd_pcm_running() is now false, period callbacks
> return early without completing the drain, and closing the stream skips
> both the stop trigger and snd_pcm_sync_stop(). On snd-dummy,
> dummy_hrtimer_free() then frees an active hrtimer, triggering an ODEBUG
> warning ("ODEBUG: free active" with hint dummy_hrtimer_callback).
>
> Add the atomic_read(&runtime->buffer_accessing) < 0 check returning -EBAD=
FD
> to snd_pcm_pre_drain_init(), matching snd_pcm_pre_start(). Because
> non-atomic operations hold buffer_accessing < 0 across their state checks
> and final state updates, and snd_pcm_action(&snd_pcm_action_drain_init,
> ...) validates and transitions the substream (and any linked substreams)
> under the stream lock, this prevents draining from starting a stream duri=
ng
> concurrent non-atomic state transitions without blocking normal
> positive-count buffer accesses.
>
> Also convert the initial pause-resume block in snd_pcm_drain() to
> scoped_guard(pcm_stream_lock_irq, substream) and perform the same
> buffer_accessing < 0 check there to avoid spuriously unpausing a paused
> stream (for example, during a concurrent snd_pcm_reset()) only to fail
> later in snd_pcm_pre_drain_init(). The check in snd_pcm_pre_drain_init()
> remains necessary because the stream lock is released across
> snd_pcm_update_linked_hw_ptr() and because it validates all substreams in=
 a
> linked group before any do_action runs.
>
> Fixes: acac7b5e0734 ("ALSA: pcm: Fix race between non-atomic ops and trig=
ger-start")
> Assisted-by: Gemini:gemini-helium Gemini:gemini-3.8-flash syzbot
> Reported-by: syzbot+b7d14fce3b99beadd809@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3Db7d14fce3b99beadd809
> Link: https://syzkaller.appspot.com/ai_job?id=3D84bda566-0139-4c22-b961-4=
8d6b24fe43e
> Signed-off-by: Chase Fiore <chasefiore@gmail.com>

[Severity: Low]
Should the Fixes: tag be dropped in favor of Cc: stable@vger.kernel.org?

Commit acac7b5e0734 ("ALSA: pcm: Fix race between non-atomic ops and
trigger-start") only added the buffer_accessing check to snd_pcm_pre_start()
and did not introduce the race in snd_pcm_drain().

> diff --git a/sound/core/pcm_native.c b/sound/core/pcm_native.c
> index 50239b7696005..850d907d03c1d 100644
> --- a/sound/core/pcm_native.c
> +++ b/sound/core/pcm_native.c

[ ... ]

> @@ -2259,11 +2261,13 @@ static int snd_pcm_drain(struct snd_pcm_substream=
 *substream,
>  	} else if (substream->f_flags & O_NONBLOCK)
>  		nonblock =3D 1;
> =20
> -	snd_pcm_stream_lock_irq(substream);
> -	/* resume pause */
> -	if (runtime->state =3D=3D SNDRV_PCM_STATE_PAUSED)
> -		snd_pcm_pause(substream, false);
> -	snd_pcm_stream_unlock_irq(substream);
> +	scoped_guard(pcm_stream_lock_irq, substream) {
> +		if (atomic_read(&runtime->buffer_accessing) < 0)
> +			return -EBADFD;
> +		/* resume pause */
> +		if (runtime->state =3D=3D SNDRV_PCM_STATE_PAUSED)
> +			snd_pcm_pause(substream, false);
> +	}
> =20
>  	result =3D snd_pcm_update_linked_hw_ptr(substream);
>  	if (result < 0)

[Severity: Medium]
Can snd_pcm_drain() still spuriously unpause linked substreams and then fail
with -EBADFD?

This check only inspects buffer_accessing on substream, while
snd_pcm_pause(substream, false) unpauses the entire linked group and
snd_pcm_pre_pause() does not check buffer_accessing.  During a concurrent
snd_pcm_reset() on linked paused substreams s2 and s1, snd_pcm_action_group=
()
locks buffer_access_lock one substream at a time without stream locks:

CPU0                                 CPU1
snd_pcm_reset(s2)                    snd_pcm_drain(s1)
  snd_pcm_action_group(...)
    __snd_pcm_buffer_access_lock(s2)
      /* s2 buffer_accessing =3D -1 */
                                       lock(s1)
                                       s1 buffer_accessing =3D=3D 0
                                       snd_pcm_pause(s1, false)
                                         /* s1, s2 -> RUNNING */
                                       unlock(s1)
                                       snd_pcm_update_linked_hw_ptr(s1)
                                       lock(s1)
                                       snd_pcm_pre_drain_init(s2)
                                         /* s2 buffer_accessing < 0 */
                                         return -EBADFD  <-- left RUNNING

Even on a single unlinked substream, releasing pcm_stream_lock_irq before
snd_pcm_update_linked_hw_ptr() leaves a window where a concurrent
snd_pcm_reset() can acquire buffer_access_lock after the stream transitions
to SNDRV_PCM_STATE_RUNNING, causing snd_pcm_pre_drain_init() to return
-EBADFD with the stream left unpaused.

Checking buffer_accessing in snd_pcm_pre_pause() would cover linked peers,
though it would not close the unlocked window before
snd_pcm_action_drain_init.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/0194bfbb-9316-4658-=
ae48-8fc293c86ecf@mail.kernel.org?part=3D1
