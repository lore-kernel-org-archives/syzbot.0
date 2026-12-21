Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870388;
	b=RFsss+e/YeCb8bSjLmAG/c57uf0SXpBvAMkPWTHHsdoacQum1p7i1dQofGVGAqnKWQG1
	 nCIF3w35RNdmS1W79B/7jCM3Cu5Fakjgf0EIpNoNzo0pFUctNvhrSNDwmLRrlXolqp2WA
	 JQdmJUsacIMvy+nQh4snbmtN8RTraIWA2QsFO3byQiOGBzxlklw54Q/noqyAE19o/QMuD
	 AxsbBitUQsnQlX1a/sN0r6ayXMefsMGcHSV9nN7N8Ec3GuI4/dSd4tlDHA6WC9zpQLs+i
	 zOFgD5i/adyPb3igQA1pllM9jSnwk+J6LP3pzXjrFk+FxcyOGUli891iEyC+nzamD5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=f+k7dZ4s1baByZQeB0Abz1V5buIeHZEaLOxf+Ip8ns4=;
	b=leme2A1YJcIgXTdcub/PmjFIMHhuEJ8kH5K8xUCRzypbmR+nwmTpYvDg+0HwzLIsDYEs
	 6j8iLB2f0dMvlf4jUgEbfeUDdqmFPC9ec9q+7Swon+yrL+xvxU76+fhV9HbJR6z/1OvBT
	 CJsAIYLGzB3VWFU/UizSxENGuRiN+RwMSOhHbjh9tv1TAWGTlx7habPJFs6NgK/885ZW/
	 +T+6uB3VuJVDvJENzEdYWA00B89eQHnIEfiFDsr/EZEJnMlhEKbV0XoxUwNp2mFdG4jME
	 m0+RXotvJoykqsS5C7wmhTdqRvlimhz0K0i3QmgqlHEbToxK3dT6K+snQbr12YZ7j5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=e0+gNVSn;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4EF6606A336
	for <syzbot@lists.linux.dev>; Mon, 21 Dec 2026 16:26:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4EF6606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=e0+gNVSn
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94c71ef500aso338311785a.2
        for <syzbot@lists.linux.dev>; Mon, 21 Dec 2026 08:26:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1797870387; x=1798475187; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f+k7dZ4s1baByZQeB0Abz1V5buIeHZEaLOxf+Ip8ns4=;
        b=e0+gNVSn4LciALQVDJ6od8+VvRUm74M+IY3YUhTg0DJs3vo8eiyxDFvlJygJItOGyJ
         oLy1SrdVH7rbJ37OSmw00jd4k2QUId90XiSA6x3GZTr3jxhHKjbdGN2AaaTtR1rfviqm
         xR086FaCePOj996mC1IfpFXNiQ8RBe5zK4E3bX1giypwa/mxhk1Cw760+ftSzSTfMDTQ
         saFeIGxyP9wfPs4RLa1bKdEoga8Vvy4xSfzQ0k+tEDd+4rDX5piK2830yrFvveZKYobB
         LPaCZeMHERSWMXCeoDtSvzWae+ouea8iwVYyXw+gCPicRJ0uGL2p7KTpE/GVn3PiSUA/
         YVPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797870387; x=1798475187;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f+k7dZ4s1baByZQeB0Abz1V5buIeHZEaLOxf+Ip8ns4=;
        b=LFlaqdIpN2hgbRbwu6s0HnfrEEcsxMPvgRBtrs5QD2o1t6L/eMiA6bYEWcz3TDyrLj
         BiNBQJwKjuv/dkdj/JjoxPR+g3QHdFKpW3EDeGB5AU6LUmipQZmtF+C5RFyXqxMSzKmU
         Vc1u1K2xHpOKFqEZt86sptFRU3UyGBvygN6pYiYxPLuL4BWvD1kcru61Umd3DOe+5mBS
         Ep1n3StF882a7nNrABqwVBAltBvfvjTOgwqxJEWtTGbpD7uWxNfFYmln8ifP9ojHKEF9
         Zn2EfZ8whv0l+BHrq7QApgTTWbpBM6H+ka2ek4Z0iN3NNp85UZ+XC5ubiHUJprvTwlkr
         oPaA==
X-Forwarded-Encrypted: i=1; AL+hErGJfiNVPUK+IjIAg/Cp894wcmnxaEB1ReK+N6cPYrAE3gUtV7JVVU5b4yQDg7szaaG8l25WQiA=@lists.linux.dev
X-Gm-Message-State: AB4q+uEqqGFtsA3KpHBQ71R+j464gPtmAlyeDNro+TMilmaiErTMj910
	mlo2J9oT3jvW14G5+xx4wyXdQTho8lTwCkgpxizcT/yazBUH/wkiOmI7rzyu3aomGg==
X-Gm-Gg: AZFdTZeNogryWWbvrGfXqhBB+n5HPHL+MciwNQpZtdZlvuWqgG7IROjUDIv/NdC29qe
	9GadK4PXl16phrGuWkwVYcneC8QcHWy2TGMdFKEZa7swguxMhGuEMhf940AqH4VMGDIVboSqrNH
	381PIevWEoOKIdMIQDpTuOmxaiVbzwf4PWqu9wbNkPxiRHZ7on8mt3enSMAVv7KbyuSxwpkg7Ov
	dGW9txsC62/2NAWXBP//kB3EkrzuA1+5RX0OzH2HAVfgyEs2EgsZQ8B6SvLt5TTkATyUnIdy5k3
	JpCjz3lQZstXFbL09a099pK359dLdDLlpTVSc44g8UFOZkhCaWGsTdLRQc3uMIHpT4Gpn7V8dRW
	1oPZ1ZriuSFvDAVtQYUSjF8Cbi1fQwe+yN08MmciQLxO2oEnmQMkUP0/WD8dgg/BSDiZVh9kAOD
	/q/Pgnqx+CG/jnsHAjehemPBc1eWobDvrzsVd5XkWzn2iuD6gttZBMNtzT4n5+eP/F/+r9ICDWL
	t8T+QDg8Q+CshcPuKHoojAD3IzVyYv5YRDdjfHIym16TjUSKjh1YQ38BbMIJy85jHjG2SynTgu8
	jr/7lbCxnsdXszV4A6gHMvC1KCynaNYY1n+s4zNF5gBeUnhwlnKQFUKgrznKWuhVCeAufFLycSh
	MD9p0sOXhX6PM70IDjg==
X-Received: by 2002:a05:620a:414f:b0:94a:c232:5bf3 with SMTP id af79cd13be357-951dd4bc941mr1482786285a.48.1797870386452;
        Mon, 21 Dec 2026 08:26:26 -0800 (PST)
Received: from rowland.harvard.edu ([2607:fb60:1011:2006:2008:aeb7:73d7:d8ff])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9527177d31bsm511601485a.9.2026.12.21.08.26.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:26:25 -0800 (PST)
Date: Mon, 21 Dec 2026 11:26:23 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Krystian Kaniewski <krystianmkaniewski@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>, linux-usb@vger.kernel.org,
	Andrzej Pietrasiewicz <andrzej.p@samsung.com>,
	Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	syzkaller-bugs@googlegroups.com,
	syzbot+da381387152f0dd8bedf@syzkaller.appspotmail.com,
	syzbot@lists.linux.dev
Subject: Re: [PATCH v2] usb: gadget: f_mass_storage: use kern_path() and
 file_open_root()
Message-ID: <b7c77bd2-766c-4535-976b-08fa08af6c1c@rowland.harvard.edu>
References: <20261221145516.1166281-2-krystianmkaniewski@gmail.com>
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221145516.1166281-2-krystianmkaniewski@gmail.com>

On Mon, Dec 21, 2026 at 03:55:14PM +0100, Krystian Kaniewski wrote:
> When a user writes a file path to a configfs attribute (such as the
> lun.0/file attribute of the USB mass storage gadget) and the path resolves
> to the same configfs filesystem, lockdep reports a recursive acquisition of
> the sb_writers lock on the same superblock. Because configfs attributes are
> regular files, vfs_write() acquires sb_writers via file_start_write() for
> the configfs superblock before invoking the store handler. The call chain
> vfs_write() into configfs_write_iter(), fsg_store_file(), fsg_lun_open(),
> filp_open(), and mnt_want_write() then attempts to acquire sb_writers again
> on the same superblock. Because configfs and sysfs cannot be frozen, this
> report is a lockdep violation rather than an actual hang.
> 
> Fix this in fsg_lun_open() by resolving the filename up front with
> kern_path() and validating that the target inode is a regular file or block
> device before opening it. The resolved path is then opened with
> file_open_root() instead of filp_open() and released with path_put(). The
> type check of the opened file is kept as before.
> 
> Fixes: ef0aa4b92cf1 ("usb: gadget: f_mass_storage: add configfs support")
> Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
> Reported-by: syzbot+da381387152f0dd8bedf@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=da381387152f0dd8bedf
> Link: https://syzkaller.appspot.com/ai_job?id=51bc4b0c-018c-49b6-ba27-c5a411bdae5b
> Signed-off-by: Krystian Kaniewski <krystianmkaniewski@gmail.com>
> ---

I don't understand how this change improves the locking situation.  The 
original code called filp_open(), which has to go through the steps of 
resolving the filename and opening the file, requiring the sb_writers 
lock.  Your new code splits these two steps into kern_path() and 
file_open_root(), but the same operations as before are carried out.  

Why doesn't the new code also require the sb_writers lock, given that 
it's doing basically the same thing as the old code?

Alan Stern

> Changes in v2:
> - Restore the file type check after opening the backing file, as requested
>   by Alan Stern.
> - Keep rc initialized to -EINVAL and use a separate variable for the
>   kern_path() error.
> 
> v1: https://lore.kernel.org/all/f403ecb8-069a-4a9a-b676-70d8f92c872e@mail.kernel.org/
> 
>  drivers/usb/gadget/function/storage_common.c | 21 ++++++++++++++++++--
>  1 file changed, 19 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/usb/gadget/function/storage_common.c b/drivers/usb/gadget/function/storage_common.c
> index f026cb714ee1..4251108e5109 100644
> --- a/drivers/usb/gadget/function/storage_common.c
> +++ b/drivers/usb/gadget/function/storage_common.c
> @@ -24,6 +24,7 @@
>  #include <linux/file.h>
>  #include <linux/fs.h>
>  #include <linux/kstrtox.h>
> +#include <linux/namei.h>
>  #include <linux/usb/composite.h>
>  
>  #include "storage_common.h"
> @@ -182,21 +183,37 @@ int fsg_lun_open(struct fsg_lun *curlun, const char *filename)
>  	struct file			*filp = NULL;
>  	int				rc = -EINVAL;
>  	struct inode			*inode = NULL;
> +	struct path			path;
>  	loff_t				size;
>  	loff_t				num_sectors;
>  	loff_t				min_sectors;
>  	unsigned int			blkbits;
>  	unsigned int			blksize;
> +	int				err;
> +
> +	err = kern_path(filename, LOOKUP_FOLLOW, &path);
> +	if (err) {
> +		LINFO(curlun, "unable to open backing file: %s\n", filename);
> +		return err;
> +	}
> +
> +	inode = d_backing_inode(path.dentry);
> +	if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode)) {
> +		LINFO(curlun, "invalid file type: %s\n", filename);
> +		path_put(&path);
> +		return -EINVAL;
> +	}
>  
>  	/* R/W if we can, R/O if we must */
>  	ro = curlun->initially_ro;
>  	if (!ro) {
> -		filp = filp_open(filename, O_RDWR | O_LARGEFILE, 0);
> +		filp = file_open_root(&path, "", O_RDWR | O_LARGEFILE, 0);
>  		if (PTR_ERR(filp) == -EROFS || PTR_ERR(filp) == -EACCES)
>  			ro = 1;
>  	}
>  	if (ro)
> -		filp = filp_open(filename, O_RDONLY | O_LARGEFILE, 0);
> +		filp = file_open_root(&path, "", O_RDONLY | O_LARGEFILE, 0);
> +	path_put(&path);
>  	if (IS_ERR(filp)) {
>  		LINFO(curlun, "unable to open backing file: %s\n", filename);
>  		return PTR_ERR(filp);
> 
> base-commit: 190437dbf86ed6ae20b8d57d45f9c559c49abfe9
> -- 
> 2.53.0
> 
